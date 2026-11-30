.class final Landroid/net/http/internal/com/google/protobuf/SchemaUtil;
.super Ljava/lang/Object;
.source "SchemaUtil.java"


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation


# static fields
.field private static final blacklist DEFAULT_LOOK_UP_START_NUMBER:I = 0x28

.field private static final blacklist GENERATED_MESSAGE_CLASS:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static final blacklist UNKNOWN_FIELD_SET_FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;"
        }
    .end annotation
.end field

.field private static final blacklist UNKNOWN_FIELD_SET_LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 23
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->getGeneratedMessageClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 25
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->getUnknownFieldSetSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    .line 26
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLiteSchema;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLiteSchema;-><init>()V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist computeMessageSize(ILandroid/net/http/internal/com/google/protobuf/AbstractMessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;
    .param p2, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 662
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeMessageSizeNoTag(Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method static blacklist computeMessageSizeNoTag(Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 3
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;
    .param p1, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 668
    nop

    .line 669
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v0

    .line 668
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v0

    return v0
.end method

.method static blacklist computeSizeBoolList(ILjava/util/List;Z)I
    .registers 6
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;Z)I"
        }
    .end annotation

    .line 605
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 606
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 607
    const/4 v1, 0x0

    return v1

    .line 609
    :cond_8
    if-eqz p2, :cond_14

    .line 611
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v1

    .line 612
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 611
    return v1

    .line 614
    :cond_14
    const/4 v1, 0x1

    invoke-static {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v1

    mul-int/2addr v1, v0

    return v1
.end method

.method static blacklist computeSizeBoolListNoTag(Ljava/util/List;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)I"
        }
    .end annotation

    .line 601
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method static blacklist computeSizeByteStringList(ILjava/util/List;)I
    .registers 6
    .param p0, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;)I"
        }
    .end annotation

    .line 707
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 708
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 709
    const/4 v1, 0x0

    return v1

    .line 711
    :cond_8
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v1

    mul-int/2addr v1, v0

    .line 712
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_22

    .line 713
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v3

    add-int/2addr v1, v3

    .line 712
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 715
    .end local v2    # "i":I
    :cond_22
    return v1
.end method

.method static blacklist computeSizeEnumList(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)I"
        }
    .end annotation

    .line 440
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 441
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 442
    const/4 v1, 0x0

    return v1

    .line 444
    :cond_8
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    move-result v1

    .line 446
    .local v1, "size":I
    if-eqz p2, :cond_18

    .line 447
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 448
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 447
    return v2

    .line 450
    :cond_18
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method static blacklist computeSizeEnumListNoTag(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 419
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 420
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 421
    const/4 v1, 0x0

    return v1

    .line 424
    :cond_8
    const/4 v1, 0x0

    .line 426
    .local v1, "size":I
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_20

    .line 427
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 428
    .local v2, "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v0, :cond_1f

    .line 429
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v4

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v4

    add-int/2addr v1, v4

    .line 428
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 431
    .end local v2    # "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v3    # "i":I
    :cond_1f
    goto :goto_35

    .line 432
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v0, :cond_35

    .line 433
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v3

    add-int/2addr v1, v3

    .line 432
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 436
    .end local v2    # "i":I
    :cond_35
    :goto_35
    return v1
.end method

.method static blacklist computeSizeFixed32List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;Z)I"
        }
    .end annotation

    .line 568
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 569
    .local v0, "length":I
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 570
    return v1

    .line 572
    :cond_8
    if-eqz p2, :cond_16

    .line 573
    mul-int/lit8 v1, v0, 0x4

    .line 574
    .local v1, "dataSize":I
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 575
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 574
    return v2

    .line 577
    .end local v1    # "dataSize":I
    :cond_16
    invoke-static {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v1

    mul-int/2addr v1, v0

    return v1
.end method

.method static blacklist computeSizeFixed32ListNoTag(Ljava/util/List;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)I"
        }
    .end annotation

    .line 564
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    return v0
.end method

.method static blacklist computeSizeFixed64List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;Z)I"
        }
    .end annotation

    .line 586
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 587
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 588
    const/4 v1, 0x0

    return v1

    .line 590
    :cond_8
    if-eqz p2, :cond_16

    .line 591
    mul-int/lit8 v1, v0, 0x8

    .line 592
    .local v1, "dataSize":I
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 593
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 592
    return v2

    .line 595
    .end local v1    # "dataSize":I
    :cond_16
    const-wide/16 v1, 0x0

    invoke-static {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v1

    mul-int/2addr v1, v0

    return v1
.end method

.method static blacklist computeSizeFixed64ListNoTag(Ljava/util/List;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)I"
        }
    .end annotation

    .line 582
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    return v0
.end method

.method static blacklist computeSizeGroupList(ILjava/util/List;)I
    .registers 6
    .param p0, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">;)I"
        }
    .end annotation

    .line 719
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/com/google/protobuf/MessageLite;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 720
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 721
    const/4 v1, 0x0

    return v1

    .line 723
    :cond_8
    const/4 v1, 0x0

    .line 724
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_1a

    .line 725
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-static {p0, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeGroupSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)I

    move-result v3

    add-int/2addr v1, v3

    .line 724
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 727
    .end local v2    # "i":I
    :cond_1a
    return v1
.end method

.method static blacklist computeSizeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)I"
        }
    .end annotation

    .line 731
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/com/google/protobuf/MessageLite;>;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 732
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 733
    const/4 v1, 0x0

    return v1

    .line 735
    :cond_8
    const/4 v1, 0x0

    .line 736
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_1a

    .line 737
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-static {p0, v3, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeGroupSize(ILandroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v3

    add-int/2addr v1, v3

    .line 736
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 739
    .end local v2    # "i":I
    :cond_1a
    return v1
.end method

.method static blacklist computeSizeInt32List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)I"
        }
    .end annotation

    .line 476
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 477
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 478
    const/4 v1, 0x0

    return v1

    .line 480
    :cond_8
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    move-result v1

    .line 482
    .local v1, "size":I
    if-eqz p2, :cond_18

    .line 483
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 484
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 483
    return v2

    .line 486
    :cond_18
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method static blacklist computeSizeInt32ListNoTag(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 455
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 456
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 457
    const/4 v1, 0x0

    return v1

    .line 460
    :cond_8
    const/4 v1, 0x0

    .line 462
    .local v1, "size":I
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_20

    .line 463
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 464
    .local v2, "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v0, :cond_1f

    .line 465
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v4

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v4

    add-int/2addr v1, v4

    .line 464
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 467
    .end local v2    # "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v3    # "i":I
    :cond_1f
    goto :goto_35

    .line 468
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v0, :cond_35

    .line 469
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v1, v3

    .line 468
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 472
    .end local v2    # "i":I
    :cond_35
    :goto_35
    return v1
.end method

.method static blacklist computeSizeInt64List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)I"
        }
    .end annotation

    .line 332
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 333
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 334
    const/4 v1, 0x0

    return v1

    .line 336
    :cond_8
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    move-result v1

    .line 338
    .local v1, "size":I
    if-eqz p2, :cond_18

    .line 339
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 340
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 339
    return v2

    .line 342
    :cond_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v3

    mul-int/2addr v2, v3

    add-int/2addr v2, v1

    return v2
.end method

.method static blacklist computeSizeInt64ListNoTag(Ljava/util/List;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    .line 311
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 312
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 313
    const/4 v1, 0x0

    return v1

    .line 316
    :cond_8
    const/4 v1, 0x0

    .line 318
    .local v1, "size":I
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_20

    .line 319
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 320
    .local v2, "primitiveList":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v0, :cond_1f

    .line 321
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v4

    add-int/2addr v1, v4

    .line 320
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 323
    .end local v2    # "primitiveList":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v3    # "i":I
    :cond_1f
    goto :goto_35

    .line 324
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v0, :cond_35

    .line 325
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v1, v3

    .line 324
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 328
    .end local v2    # "i":I
    :cond_35
    :goto_35
    return v1
.end method

.method static blacklist computeSizeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)I"
        }
    .end annotation

    .line 648
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    if-eqz v0, :cond_c

    .line 649
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLazyFieldSize(ILandroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I

    move-result v0

    return v0

    .line 651
    :cond_c
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;

    invoke-static {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeMessageSize(ILandroid/net/http/internal/com/google/protobuf/AbstractMessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v0

    return v0
.end method

.method static blacklist computeSizeMessageList(ILjava/util/List;)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)I"
        }
    .end annotation

    .line 673
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 674
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 675
    const/4 v1, 0x0

    return v1

    .line 677
    :cond_8
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v1

    mul-int/2addr v1, v0

    .line 678
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    if-ge v2, v0, :cond_2c

    .line 679
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 680
    .local v3, "value":Ljava/lang/Object;
    instance-of v4, v3, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    if-eqz v4, :cond_21

    .line 681
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLazyFieldSizeNoTag(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I

    move-result v4

    add-int/2addr v1, v4

    goto :goto_29

    .line 683
    :cond_21
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeMessageSizeNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)I

    move-result v4

    add-int/2addr v1, v4

    .line 678
    .end local v3    # "value":Ljava/lang/Object;
    :goto_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 686
    .end local v2    # "i":I
    :cond_2c
    return v1
.end method

.method static blacklist computeSizeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 8
    .param p0, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)I"
        }
    .end annotation

    .line 690
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 691
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 692
    const/4 v1, 0x0

    return v1

    .line 694
    :cond_8
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v1

    mul-int/2addr v1, v0

    .line 695
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    if-ge v2, v0, :cond_2c

    .line 696
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 697
    .local v3, "value":Ljava/lang/Object;
    instance-of v4, v3, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    if-eqz v4, :cond_21

    .line 698
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLazyFieldSizeNoTag(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)I

    move-result v4

    add-int/2addr v1, v4

    goto :goto_29

    .line 700
    :cond_21
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;

    invoke-static {v4, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeMessageSizeNoTag(Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;Landroid/net/http/internal/com/google/protobuf/Schema;)I

    move-result v4

    add-int/2addr v1, v4

    .line 695
    .end local v3    # "value":Ljava/lang/Object;
    :goto_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 703
    .end local v2    # "i":I
    :cond_2c
    return v1
.end method

.method static blacklist computeSizeSInt32List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)I"
        }
    .end annotation

    .line 548
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 549
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 550
    const/4 v1, 0x0

    return v1

    .line 553
    :cond_8
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    move-result v1

    .line 555
    .local v1, "size":I
    if-eqz p2, :cond_18

    .line 556
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 557
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 556
    return v2

    .line 559
    :cond_18
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method static blacklist computeSizeSInt32ListNoTag(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 527
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 528
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 529
    const/4 v1, 0x0

    return v1

    .line 532
    :cond_8
    const/4 v1, 0x0

    .line 534
    .local v1, "size":I
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_20

    .line 535
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 536
    .local v2, "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v0, :cond_1f

    .line 537
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v4

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v4

    add-int/2addr v1, v4

    .line 536
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 539
    .end local v2    # "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v3    # "i":I
    :cond_1f
    goto :goto_35

    .line 540
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v0, :cond_35

    .line 541
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v1, v3

    .line 540
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 544
    .end local v2    # "i":I
    :cond_35
    :goto_35
    return v1
.end method

.method static blacklist computeSizeSInt64List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)I"
        }
    .end annotation

    .line 404
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 405
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 406
    const/4 v1, 0x0

    return v1

    .line 408
    :cond_8
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    move-result v1

    .line 410
    .local v1, "size":I
    if-eqz p2, :cond_18

    .line 411
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 412
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 411
    return v2

    .line 414
    :cond_18
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method static blacklist computeSizeSInt64ListNoTag(Ljava/util/List;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    .line 383
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 384
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 385
    const/4 v1, 0x0

    return v1

    .line 388
    :cond_8
    const/4 v1, 0x0

    .line 390
    .local v1, "size":I
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_20

    .line 391
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 392
    .local v2, "primitiveList":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v0, :cond_1f

    .line 393
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v4

    add-int/2addr v1, v4

    .line 392
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 395
    .end local v2    # "primitiveList":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v3    # "i":I
    :cond_1f
    goto :goto_35

    .line 396
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v0, :cond_35

    .line 397
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v1, v3

    .line 396
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 400
    .end local v2    # "i":I
    :cond_35
    :goto_35
    return v1
.end method

.method static blacklist computeSizeStringList(ILjava/util/List;)I
    .registers 8
    .param p0, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)I"
        }
    .end annotation

    .line 619
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 620
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 621
    const/4 v1, 0x0

    return v1

    .line 623
    :cond_8
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v1

    mul-int/2addr v1, v0

    .line 624
    .local v1, "size":I
    instance-of v2, p1, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    if-eqz v2, :cond_34

    .line 625
    move-object v2, p1

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 626
    .local v2, "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_15
    if-ge v3, v0, :cond_33

    .line 627
    invoke-interface {v2, v3}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

    move-result-object v4

    .line 628
    .local v4, "value":Ljava/lang/Object;
    instance-of v5, v4, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v5, :cond_28

    .line 629
    move-object v5, v4

    check-cast v5, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v5

    add-int/2addr v1, v5

    goto :goto_30

    .line 631
    :cond_28
    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v1, v5

    .line 626
    .end local v4    # "value":Ljava/lang/Object;
    :goto_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 634
    .end local v2    # "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    .end local v3    # "i":I
    :cond_33
    goto :goto_53

    .line 635
    :cond_34
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_35
    if-ge v2, v0, :cond_53

    .line 636
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 637
    .local v3, "value":Ljava/lang/Object;
    instance-of v4, v3, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v4, :cond_48

    .line 638
    move-object v4, v3

    check-cast v4, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result v4

    add-int/2addr v1, v4

    goto :goto_50

    .line 640
    :cond_48
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v1, v4

    .line 635
    .end local v3    # "value":Ljava/lang/Object;
    :goto_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    .line 644
    .end local v2    # "i":I
    :cond_53
    :goto_53
    return v1
.end method

.method static blacklist computeSizeUInt32List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)I"
        }
    .end annotation

    .line 512
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 513
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 514
    const/4 v1, 0x0

    return v1

    .line 516
    :cond_8
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    move-result v1

    .line 518
    .local v1, "size":I
    if-eqz p2, :cond_18

    .line 519
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 520
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 519
    return v2

    .line 522
    :cond_18
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method static blacklist computeSizeUInt32ListNoTag(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 491
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 492
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 493
    const/4 v1, 0x0

    return v1

    .line 496
    :cond_8
    const/4 v1, 0x0

    .line 498
    .local v1, "size":I
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_20

    .line 499
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 500
    .local v2, "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v0, :cond_1f

    .line 501
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v4

    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v4

    add-int/2addr v1, v4

    .line 500
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 503
    .end local v2    # "primitiveList":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v3    # "i":I
    :cond_1f
    goto :goto_35

    .line 504
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v0, :cond_35

    .line 505
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v1, v3

    .line 504
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 508
    .end local v2    # "i":I
    :cond_35
    :goto_35
    return v1
.end method

.method static blacklist computeSizeUInt64List(ILjava/util/List;Z)I
    .registers 7
    .param p0, "fieldNumber"    # I
    .param p2, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)I"
        }
    .end annotation

    .line 368
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 369
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 370
    const/4 v1, 0x0

    return v1

    .line 372
    :cond_8
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    move-result v1

    .line 374
    .local v1, "size":I
    if-eqz p2, :cond_18

    .line 375
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    .line 376
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v3

    add-int/2addr v2, v3

    .line 375
    return v2

    .line 378
    :cond_18
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method static blacklist computeSizeUInt64ListNoTag(Ljava/util/List;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    .line 347
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 348
    .local v0, "length":I
    if-nez v0, :cond_8

    .line 349
    const/4 v1, 0x0

    return v1

    .line 352
    :cond_8
    const/4 v1, 0x0

    .line 354
    .local v1, "size":I
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_20

    .line 355
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 356
    .local v2, "primitiveList":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v0, :cond_1f

    .line 357
    invoke-virtual {v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v4

    add-int/2addr v1, v4

    .line 356
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 359
    .end local v2    # "primitiveList":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v3    # "i":I
    :cond_1f
    goto :goto_35

    .line 360
    :cond_20
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_21
    if-ge v2, v0, :cond_35

    .line 361
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v1, v3

    .line 360
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 364
    .end local v2    # "i":I
    :cond_35
    :goto_35
    return v1
.end method

.method static blacklist filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 11
    .param p0, "containerMessage"    # Ljava/lang/Object;
    .param p1, "number"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<",
            "*>;TUB;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;)TUB;"
        }
    .end annotation

    .line 911
    .local p2, "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .local p3, "enumMap":Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;, "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<*>;"
    .local p4, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p5, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    if-nez p3, :cond_3

    .line 912
    return-object p4

    .line 915
    :cond_3
    instance-of v0, p2, Ljava/util/RandomAccess;

    if-eqz v0, :cond_3d

    .line 916
    const/4 v0, 0x0

    .line 917
    .local v0, "writePos":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    .line 918
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "readPos":I
    :goto_d
    if-ge v2, v1, :cond_33

    .line 919
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 920
    .local v3, "enumValue":I
    invoke-interface {p3, v3}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;->findValueByNumber(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    move-result-object v4

    if-eqz v4, :cond_2b

    .line 921
    if-eq v2, v0, :cond_28

    .line 922
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v0, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 924
    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_30

    .line 926
    :cond_2b
    nop

    .line 927
    invoke-static {p0, p1, v3, p4, p5}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    .line 918
    .end local v3    # "enumValue":I
    :goto_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 931
    .end local v2    # "readPos":I
    :cond_33
    if-eq v0, v1, :cond_3c

    .line 932
    invoke-interface {p2, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 934
    .end local v0    # "writePos":I
    .end local v1    # "size":I
    :cond_3c
    goto :goto_60

    .line 935
    :cond_3d
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :goto_41
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    .line 936
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 937
    .local v1, "enumValue":I
    invoke-interface {p3, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;->findValueByNumber(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    move-result-object v2

    if-nez v2, :cond_5f

    .line 938
    nop

    .line 939
    invoke-static {p0, p1, v1, p4, p5}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    .line 941
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 943
    .end local v1    # "enumValue":I
    :cond_5f
    goto :goto_41

    .line 945
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :cond_60
    :goto_60
    return-object p4
.end method

.method static blacklist filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 11
    .param p0, "containerMessage"    # Ljava/lang/Object;
    .param p1, "number"    # I
    .param p3, "enumVerifier"    # Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;",
            "TUB;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;)TUB;"
        }
    .end annotation

    .line 957
    .local p2, "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .local p4, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p5, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    if-nez p3, :cond_3

    .line 958
    return-object p4

    .line 961
    :cond_3
    instance-of v0, p2, Ljava/util/RandomAccess;

    if-eqz v0, :cond_3d

    .line 962
    const/4 v0, 0x0

    .line 963
    .local v0, "writePos":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    .line 964
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "readPos":I
    :goto_d
    if-ge v2, v1, :cond_33

    .line 965
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 966
    .local v3, "enumValue":I
    invoke-interface {p3, v3}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 967
    if-eq v2, v0, :cond_28

    .line 968
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v0, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 970
    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_30

    .line 972
    :cond_2b
    nop

    .line 973
    invoke-static {p0, p1, v3, p4, p5}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    .line 964
    .end local v3    # "enumValue":I
    :goto_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 977
    .end local v2    # "readPos":I
    :cond_33
    if-eq v0, v1, :cond_3c

    .line 978
    invoke-interface {p2, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 980
    .end local v0    # "writePos":I
    .end local v1    # "size":I
    :cond_3c
    goto :goto_60

    .line 981
    :cond_3d
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :goto_41
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    .line 982
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 983
    .local v1, "enumValue":I
    invoke-interface {p3, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v2

    if-nez v2, :cond_5f

    .line 984
    nop

    .line 985
    invoke-static {p0, p1, v1, p4, p5}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    .line 987
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 989
    .end local v1    # "enumValue":I
    :cond_5f
    goto :goto_41

    .line 991
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Integer;>;"
    :cond_60
    :goto_60
    return-object p4
.end method

.method private static blacklist getGeneratedMessageClass()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 802
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 803
    return-object v1

    .line 808
    :cond_6
    :try_start_6
    const-string v0, "com.google.protobuf.GeneratedMessage"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    return-object v0

    .line 809
    :catchall_d
    move-exception v0

    .line 810
    .local v0, "e":Ljava/lang/Throwable;
    return-object v1
.end method

.method static blacklist getMapDefaultEntry(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 827
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 828
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->toCamelCase(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "DefaultEntryHolder"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 829
    .local v0, "holder":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    .line 830
    .local v2, "fields":[Ljava/lang/reflect/Field;
    array-length v3, v2

    if-ne v3, v1, :cond_39

    .line 837
    const/4 v1, 0x0

    aget-object v1, v2, v1

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getStaticObject(Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 831
    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to look up map field default entry holder class for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 835
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p1    # "name":Ljava/lang/String;
    throw v1
    :try_end_60
    .catchall {:try_start_0 .. :try_end_60} :catchall_60

    .line 838
    .end local v0    # "holder":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "fields":[Ljava/lang/reflect/Field;
    .restart local p0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_60
    move-exception v0

    .line 839
    .local v0, "t":Ljava/lang/Throwable;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static blacklist getUnknownFieldSetSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;"
        }
    .end annotation

    .line 791
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->getUnknownFieldSetSchemaClass()Ljava/lang/Class;

    move-result-object v1

    .line 792
    .local v1, "clz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v1, :cond_8

    .line 793
    return-object v0

    .line 795
    :cond_8
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_18

    return-object v2

    .line 796
    .end local v1    # "clz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catchall_18
    move-exception v1

    .line 797
    .local v1, "t":Ljava/lang/Throwable;
    return-object v0
.end method

.method private static blacklist getUnknownFieldSetSchemaClass()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 815
    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 816
    return-object v1

    .line 819
    :cond_6
    :try_start_6
    const-string v0, "com.google.protobuf.UnknownFieldSetSchema"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    return-object v0

    .line 820
    :catchall_d
    move-exception v0

    .line 821
    .local v0, "e":Ljava/lang/Throwable;
    return-object v1
.end method

.method static blacklist mergeExtensions(Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "FT::",
            "Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TFT;>;>(",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<",
            "TFT;>;TT;TT;)V"
        }
    .end annotation

    .line 887
    .local p0, "schema":Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;, "Landroid/net/http/internal/com/google/protobuf/ExtensionSchema<TFT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v0

    .line 888
    .local v0, "otherExtensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TFT;>;"
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    .line 889
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v1

    .line 890
    .local v1, "messageExtensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TFT;>;"
    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/FieldSet;)V

    .line 892
    .end local v1    # "messageExtensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<TFT;>;"
    :cond_11
    return-void
.end method

.method static blacklist mergeMap(Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V
    .registers 7
    .param p0, "mapFieldSchema"    # Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;
    .param p3, "offset"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;",
            "TT;TT;J)V"
        }
    .end annotation

    .line 879
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "o":Ljava/lang/Object;, "TT;"
    nop

    .line 881
    invoke-static {p1, p3, p4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 880
    invoke-interface {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 882
    .local v0, "merged":Ljava/lang/Object;
    invoke-static {p1, p3, p4, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 883
    return-void
.end method

.method static blacklist mergeUnknownFields(Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;TT;TT;)V"
        }
    .end annotation

    .line 896
    .local p0, "schema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 897
    .local v0, "messageUnknowns":Ljava/lang/Object;, "TUT;"
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 898
    .local v1, "otherUnknowns":Ljava/lang/Object;, "TUT;"
    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 899
    .local v2, "merged":Ljava/lang/Object;, "TUT;"
    invoke-virtual {p0, p1, v2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 900
    return-void
.end method

.method public static blacklist requireGeneratedMessage(Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 40
    .local p0, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_21

    sget-boolean v0, Landroid/net/http/internal/com/google/protobuf/Protobuf;->assumeLiteRuntime:Z

    if-nez v0, :cond_21

    sget-object v0, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v0, :cond_21

    sget-object v0, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_21

    .line 44
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Message classes must extend GeneratedMessage or GeneratedMessageLite"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 47
    :cond_21
    :goto_21
    return-void
.end method

.method static blacklist safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3
    .param p0, "a"    # Ljava/lang/Object;
    .param p1, "b"    # Ljava/lang/Object;

    .line 875
    if-eq p0, p1, :cond_d

    if-eqz p0, :cond_b

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method public static blacklist shouldUseTableSwitch(III)Z
    .registers 19
    .param p0, "lo"    # I
    .param p1, "hi"    # I
    .param p2, "numFields"    # I

    .line 771
    move/from16 v0, p1

    move/from16 v1, p2

    const/16 v2, 0x28

    const/4 v3, 0x1

    if-ge v0, v2, :cond_a

    .line 772
    return v3

    .line 774
    :cond_a
    int-to-long v4, v0

    move/from16 v2, p0

    int-to-long v6, v2

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    .line 775
    .local v4, "tableSpaceCost":J
    const-wide/16 v6, 0x3

    .line 776
    .local v6, "tableTimeCost":J
    const-wide/16 v8, 0x2

    int-to-long v10, v1

    mul-long/2addr v10, v8

    const-wide/16 v8, 0x3

    add-long/2addr v10, v8

    .line 777
    .local v10, "lookupSpaceCost":J
    int-to-long v12, v1

    add-long/2addr v12, v8

    .line 778
    .local v12, "lookupTimeCost":J
    mul-long v14, v6, v8

    add-long/2addr v14, v4

    mul-long/2addr v8, v12

    add-long/2addr v8, v10

    cmp-long v8, v14, v8

    if-gtz v8, :cond_27

    goto :goto_28

    :cond_27
    const/4 v3, 0x0

    :goto_28
    return v3
.end method

.method public static blacklist shouldUseTableSwitch([Landroid/net/http/internal/com/google/protobuf/FieldInfo;)Z
    .registers 4
    .param p0, "fields"    # [Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    .line 750
    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    .line 751
    return v1

    .line 754
    :cond_5
    aget-object v0, p0, v1

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v0

    .line 755
    .local v0, "lo":I
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    aget-object v1, p0, v1

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v1

    .line 756
    .local v1, "hi":I
    array-length v2, p0

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->shouldUseTableSwitch(III)Z

    move-result v2

    return v2
.end method

.method static blacklist storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 7
    .param p0, "containerMessage"    # Ljava/lang/Object;
    .param p1, "number"    # I
    .param p2, "enumValue"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "IITUB;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;)TUB;"
        }
    .end annotation

    .line 1002
    .local p3, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p4, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    if-nez p3, :cond_6

    .line 1003
    invoke-virtual {p4, p0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 1005
    :cond_6
    int-to-long v0, p2

    invoke-virtual {p4, p3, p1, v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;->addVarint(Ljava/lang/Object;IJ)V

    .line 1006
    return-object p3
.end method

.method static blacklist toCamelCase(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 6
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "capNext"    # Z

    .line 844
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 845
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4f

    .line 846
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 848
    .local v2, "c":C
    const/16 v3, 0x61

    if-gt v3, v2, :cond_26

    const/16 v3, 0x7a

    if-gt v2, v3, :cond_26

    .line 849
    if-eqz p1, :cond_21

    .line 850
    add-int/lit8 v3, v2, -0x20

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_24

    .line 852
    :cond_21
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 854
    :goto_24
    const/4 p1, 0x0

    goto :goto_4c

    .line 855
    :cond_26
    const/16 v3, 0x41

    if-gt v3, v2, :cond_3e

    const/16 v3, 0x5a

    if-gt v2, v3, :cond_3e

    .line 856
    if-nez v1, :cond_39

    if-nez p1, :cond_39

    .line 858
    add-int/lit8 v3, v2, 0x20

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3c

    .line 860
    :cond_39
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 862
    :goto_3c
    const/4 p1, 0x0

    goto :goto_4c

    .line 863
    :cond_3e
    const/16 v3, 0x30

    if-gt v3, v2, :cond_4b

    const/16 v3, 0x39

    if-gt v2, v3, :cond_4b

    .line 864
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 865
    const/4 p1, 0x1

    goto :goto_4c

    .line 867
    :cond_4b
    const/4 p1, 0x1

    .line 845
    .end local v2    # "c":C
    :goto_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 870
    .end local v1    # "i":I
    :cond_4f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist unknownFieldSetFullSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;"
        }
    .end annotation

    .line 782
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    return-object v0
.end method

.method public static blacklist unknownFieldSetLiteSchema()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "**>;"
        }
    .end annotation

    .line 786
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;

    return-object v0
.end method

.method public static blacklist writeBool(IZLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Z
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    if-eqz p1, :cond_6

    .line 129
    const/4 v0, 0x1

    invoke-interface {p2, p0, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBool(IZ)V

    .line 131
    :cond_6
    return-void
.end method

.method public static blacklist writeBoolList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 255
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBoolList(ILjava/util/List;Z)V

    .line 257
    :cond_b
    return-void
.end method

.method public static blacklist writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 151
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 153
    :cond_b
    return-void
.end method

.method public static blacklist writeBytesList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 269
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytesList(ILjava/util/List;)V

    .line 271
    :cond_b
    return-void
.end method

.method public static blacklist writeDouble(IDLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 8
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # D
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    .line 51
    invoke-interface {p3, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDouble(ID)V

    .line 53
    :cond_d
    return-void
.end method

.method public static blacklist writeDoubleList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Double;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 164
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeDoubleList(ILjava/util/List;Z)V

    .line 166
    :cond_b
    return-void
.end method

.method public static blacklist writeEnum(IILandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 3
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    if-eqz p1, :cond_5

    .line 123
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnum(II)V

    .line 125
    :cond_5
    return-void
.end method

.method public static blacklist writeEnumList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 248
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeEnumList(ILjava/util/List;Z)V

    .line 250
    :cond_b
    return-void
.end method

.method public static blacklist writeFixed32(IILandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 3
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    if-eqz p1, :cond_5

    .line 111
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32(II)V

    .line 113
    :cond_5
    return-void
.end method

.method public static blacklist writeFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 233
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 234
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed32List(ILjava/util/List;Z)V

    .line 236
    :cond_b
    return-void
.end method

.method public static blacklist writeFixed64(IJLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 6
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_9

    .line 81
    invoke-interface {p3, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64(IJ)V

    .line 83
    :cond_9
    return-void
.end method

.method public static blacklist writeFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 198
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 199
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFixed64List(ILjava/util/List;Z)V

    .line 201
    :cond_b
    return-void
.end method

.method public static blacklist writeFloat(IFLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # F
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    if-eqz v0, :cond_9

    .line 57
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloat(IF)V

    .line 59
    :cond_9
    return-void
.end method

.method public static blacklist writeFloatList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 171
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeFloatList(ILjava/util/List;Z)V

    .line 173
    :cond_b
    return-void
.end method

.method public static blacklist writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 299
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeGroupList(ILjava/util/List;)V

    .line 301
    :cond_b
    return-void
.end method

.method public static blacklist writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 305
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    .local p3, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 306
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeGroupList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 308
    :cond_b
    return-void
.end method

.method public static blacklist writeInt32(IILandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 3
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    if-eqz p1, :cond_5

    .line 93
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32(II)V

    .line 95
    :cond_5
    return-void
.end method

.method public static blacklist writeInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 213
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt32List(ILjava/util/List;Z)V

    .line 215
    :cond_b
    return-void
.end method

.method public static blacklist writeInt64(IJLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 6
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_9

    .line 63
    invoke-interface {p3, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64(IJ)V

    .line 65
    :cond_9
    return-void
.end method

.method public static blacklist writeInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 178
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeInt64List(ILjava/util/List;Z)V

    .line 180
    :cond_b
    return-void
.end method

.method public static blacklist writeLazyFieldList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 6
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    if-eqz p1, :cond_1d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 290
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 291
    .local v1, "item":Ljava/lang/Object;
    move-object v2, v1

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    invoke-virtual {v2, p2, p0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/Writer;I)V

    .line 292
    .end local v1    # "item":Ljava/lang/Object;
    goto :goto_c

    .line 294
    :cond_1d
    return-void
.end method

.method public static blacklist writeMessage(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 3
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    if-eqz p1, :cond_5

    .line 157
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;)V

    .line 159
    :cond_5
    return-void
.end method

.method public static blacklist writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 275
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 276
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessageList(ILjava/util/List;)V

    .line 278
    :cond_b
    return-void
.end method

.method public static blacklist writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Landroid/net/http/internal/com/google/protobuf/Schema;)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<*>;"
    .local p3, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 283
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessageList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;)V

    .line 285
    :cond_b
    return-void
.end method

.method public static blacklist writeSFixed32(IILandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 3
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    if-eqz p1, :cond_5

    .line 117
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32(II)V

    .line 119
    :cond_5
    return-void
.end method

.method public static blacklist writeSFixed32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 241
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed32List(ILjava/util/List;Z)V

    .line 243
    :cond_b
    return-void
.end method

.method public static blacklist writeSFixed64(IJLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 6
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_9

    .line 87
    invoke-interface {p3, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64(IJ)V

    .line 89
    :cond_9
    return-void
.end method

.method public static blacklist writeSFixed64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 206
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSFixed64List(ILjava/util/List;Z)V

    .line 208
    :cond_b
    return-void
.end method

.method public static blacklist writeSInt32(IILandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 3
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    if-eqz p1, :cond_5

    .line 105
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32(II)V

    .line 107
    :cond_5
    return-void
.end method

.method public static blacklist writeSInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 226
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 227
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt32List(ILjava/util/List;Z)V

    .line 229
    :cond_b
    return-void
.end method

.method public static blacklist writeSInt64(IJLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 6
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_9

    .line 75
    invoke-interface {p3, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64(IJ)V

    .line 77
    :cond_9
    return-void
.end method

.method public static blacklist writeSInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 192
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeSInt64List(ILjava/util/List;Z)V

    .line 194
    :cond_b
    return-void
.end method

.method public static blacklist writeString(ILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 135
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeStringInternal(ILjava/lang/String;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    goto :goto_11

    .line 137
    :cond_b
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/Writer;)V

    .line 139
    :goto_11
    return-void
.end method

.method private static blacklist writeStringInternal(ILjava/lang/String;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 144
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeString(ILjava/lang/String;)V

    .line 146
    :cond_b
    return-void
.end method

.method public static blacklist writeStringList(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 4
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 262
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeStringList(ILjava/util/List;)V

    .line 264
    :cond_b
    return-void
.end method

.method public static blacklist writeUInt32(IILandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 3
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    if-eqz p1, :cond_5

    .line 99
    invoke-interface {p2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32(II)V

    .line 101
    :cond_5
    return-void
.end method

.method public static blacklist writeUInt32List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 220
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt32List(ILjava/util/List;Z)V

    .line 222
    :cond_b
    return-void
.end method

.method public static blacklist writeUInt64(IJLandroid/net/http/internal/com/google/protobuf/Writer;)V
    .registers 6
    .param p0, "fieldNumber"    # I
    .param p1, "value"    # J
    .param p3, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-eqz v0, :cond_9

    .line 69
    invoke-interface {p3, p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64(IJ)V

    .line 71
    :cond_9
    return-void
.end method

.method public static blacklist writeUInt64List(ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Writer;Z)V
    .registers 5
    .param p0, "fieldNumber"    # I
    .param p2, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p3, "packed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/Writer;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    .local p1, "value":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 185
    invoke-interface {p2, p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeUInt64List(ILjava/util/List;Z)V

    .line 187
    :cond_b
    return-void
.end method
