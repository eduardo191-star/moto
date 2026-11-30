.class abstract Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;
.super Ljava/lang/Object;
.source "SchemaUtil.java"


# static fields
.field private static final GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

.field private static final UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

.field private static final UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->getGeneratedMessageClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 25
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->getUnknownFieldSetSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 26
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    return-void
.end method

.method static computeGroupSize(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I
    .registers 3

    .line 736
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeGroupSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method static computeGroupSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I
    .registers 2

    .line 725
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result p0

    return p0
.end method

.method static computeMessageSize(ILcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I
    .registers 3

    .line 662
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeMessageSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method static computeMessageSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I
    .registers 2

    .line 669
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result p0

    .line 668
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p0

    return p0
.end method

.method static computeSizeBoolList(ILjava/util/List;Z)I
    .registers 3

    .line 605
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    if-eqz p2, :cond_14

    .line 611
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 612
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    :cond_14
    const/4 p2, 0x1

    .line 614
    invoke-static {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result p0

    mul-int/2addr p1, p0

    return p1
.end method

.method static computeSizeBoolListNoTag(Ljava/util/List;)I
    .registers 1

    .line 601
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method static computeSizeByteStringList(ILjava/util/List;)I
    .registers 4

    .line 707
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 711
    :cond_8
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    .line 712
    :goto_d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-ge v1, p0, :cond_21

    .line 713
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result p0

    add-int/2addr v0, p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_21
    return v0
.end method

.method static computeSizeEnumList(ILjava/util/List;Z)I
    .registers 4

    .line 440
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 444
    :cond_8
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 447
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 448
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 450
    :cond_18
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeEnumListNoTag(Ljava/util/List;)I
    .registers 5

    .line 419
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 426
    :cond_8
    instance-of v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 427
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 429
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    return v2

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v1, v0, :cond_33

    .line 433
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeFixed32List(ILjava/util/List;Z)I
    .registers 4

    .line 568
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    if-eqz p2, :cond_16

    mul-int/lit8 p1, p1, 0x4

    .line 574
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 575
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 577
    :cond_16
    invoke-static {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result p0

    mul-int/2addr p1, p0

    return p1
.end method

.method static computeSizeFixed32ListNoTag(Ljava/util/List;)I
    .registers 1

    .line 564
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    mul-int/lit8 p0, p0, 0x4

    return p0
.end method

.method static computeSizeFixed64List(ILjava/util/List;Z)I
    .registers 5

    .line 586
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    if-eqz p2, :cond_16

    mul-int/lit8 p1, p1, 0x8

    .line 592
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 593
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    :cond_16
    const-wide/16 v0, 0x0

    .line 595
    invoke-static {p0, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result p0

    mul-int/2addr p1, p0

    return p1
.end method

.method static computeSizeFixed64ListNoTag(Ljava/util/List;)I
    .registers 1

    .line 582
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    mul-int/lit8 p0, p0, 0x8

    return p0
.end method

.method static computeSizeGroupList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I
    .registers 7

    .line 752
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    move v2, v1

    :goto_9
    if-ge v1, v0, :cond_19

    .line 758
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    invoke-static {p0, v3, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeGroupSize(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_19
    return v2
.end method

.method static computeSizeInt32List(ILjava/util/List;Z)I
    .registers 4

    .line 476
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 480
    :cond_8
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 483
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 484
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 486
    :cond_18
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 455
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 462
    :cond_8
    instance-of v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 463
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 465
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    return v2

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v1, v0, :cond_33

    .line 469
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeInt64List(ILjava/util/List;Z)I
    .registers 4

    .line 332
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 336
    :cond_8
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    move-result v0

    if-eqz p2, :cond_18

    .line 339
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 340
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 342
    :cond_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr v0, p1

    return v0
.end method

.method static computeSizeInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 311
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 318
    :cond_8
    instance-of v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_1e

    .line 319
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 321
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    return v2

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v1, v0, :cond_33

    .line 325
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I
    .registers 3

    .line 651
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;

    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeMessageSize(ILcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result p0

    return p0
.end method

.method static computeSizeMessageList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I
    .registers 6

    .line 690
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 694
    :cond_8
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr p0, v0

    :goto_d
    if-ge v1, v0, :cond_1d

    .line 696
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 700
    check-cast v2, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;

    invoke-static {v2, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeMessageSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v2

    add-int/2addr p0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_1d
    return p0
.end method

.method static computeSizeSInt32List(ILjava/util/List;Z)I
    .registers 4

    .line 548
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 553
    :cond_8
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 556
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 557
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 559
    :cond_18
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeSInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 527
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 534
    :cond_8
    instance-of v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 535
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 537
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    return v2

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v1, v0, :cond_33

    .line 541
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeSInt64List(ILjava/util/List;Z)I
    .registers 4

    .line 404
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 408
    :cond_8
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 411
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 412
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 414
    :cond_18
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeSInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 383
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 390
    :cond_8
    instance-of v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_1e

    .line 391
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 393
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    return v2

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v1, v0, :cond_33

    .line 397
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeStringList(ILjava/util/List;)I
    .registers 6

    .line 619
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 623
    :cond_8
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr p0, v0

    :goto_d
    if-ge v1, v0, :cond_29

    .line 636
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 637
    instance-of v3, v2, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    if-eqz v3, :cond_1f

    .line 638
    check-cast v2, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result v2

    :goto_1d
    add-int/2addr p0, v2

    goto :goto_26

    .line 640
    :cond_1f
    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v2

    goto :goto_1d

    :goto_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_29
    return p0
.end method

.method static computeSizeUInt32List(ILjava/util/List;Z)I
    .registers 4

    .line 512
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 516
    :cond_8
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 519
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 520
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 522
    :cond_18
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeUInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 491
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 498
    :cond_8
    instance-of v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 499
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 501
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    return v2

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v1, v0, :cond_33

    .line 505
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeUInt64List(ILjava/util/List;Z)I
    .registers 4

    .line 368
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 372
    :cond_8
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 375
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 376
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 378
    :cond_18
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeUInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 347
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 354
    :cond_8
    instance-of v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_1e

    .line 355
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 357
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1d
    return v2

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v1, v0, :cond_33

    .line 361
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 12

    if-nez p3, :cond_3

    return-object p4

    .line 982
    :cond_3
    instance-of v0, p2, Ljava/util/RandomAccess;

    if-eqz v0, :cond_38

    .line 984
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_d
    if-ge v1, v0, :cond_2e

    .line 986
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 987
    invoke-interface {p3, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v5

    if-eqz v5, :cond_27

    if-eq v1, v2, :cond_24

    .line 989
    invoke-interface {p2, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 994
    :cond_27
    invoke-static {p0, p1, v4, p4, p5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    :goto_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_2e
    if-eq v2, v0, :cond_37

    .line 999
    invoke-interface {p2, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_37
    return-object p4

    .line 1002
    :cond_38
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3c
    :goto_3c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 1003
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1004
    invoke-interface {p3, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v1

    if-nez v1, :cond_3c

    .line 1006
    invoke-static {p0, p1, v0, p4, p5}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    .line 1008
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_3c

    :cond_5a
    return-object p4
.end method

.method private static getGeneratedMessageClass()Ljava/lang/Class;
    .registers 2

    .line 823
    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->assumeLiteRuntime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 829
    :cond_6
    :try_start_6
    const-string v0, "com.android.permission.jarjar.com.google.protobuf.GeneratedMessage"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    return-object v0

    :catchall_d
    return-object v1
.end method

.method private static getUnknownFieldSetSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;
    .registers 3

    const/4 v0, 0x0

    .line 812
    :try_start_1
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->getUnknownFieldSetSchemaClass()Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_8

    return-object v0

    :cond_8
    const/4 v2, 0x0

    .line 816
    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_16

    return-object v1

    :catchall_16
    return-object v0
.end method

.method private static getUnknownFieldSetSchemaClass()Ljava/lang/Class;
    .registers 2

    .line 836
    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->assumeLiteRuntime:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 840
    :cond_6
    :try_start_6
    const-string v0, "com.android.permission.jarjar.com.google.protobuf.UnknownFieldSetSchema"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    return-object v0

    :catchall_d
    return-object v1
.end method

.method static mergeExtensions(Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 908
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p2

    .line 909
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 910
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 911
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->mergeFrom(Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;)V

    :cond_11
    return-void
.end method

.method static mergeMap(Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V
    .registers 6

    .line 902
    invoke-static {p1, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    .line 901
    invoke-interface {p0, v0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 903
    invoke-static {p1, p3, p4, p0}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method static mergeUnknownFields(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 917
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 918
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 919
    invoke-virtual {p0, v0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 920
    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static requireGeneratedMessage(Ljava/lang/Class;)V
    .registers 2

    .line 40
    const-class v0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1f

    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->assumeLiteRuntime:Z

    if-nez v0, :cond_1f

    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v0, :cond_1f

    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_1f

    .line 44
    :cond_17
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Message classes must extend GeneratedMessage or GeneratedMessageLite"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1f
    :goto_1f
    return-void
.end method

.method static safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    if-eq p0, p1, :cond_d

    if-eqz p0, :cond_b

    .line 896
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x1

    return p0
.end method

.method static storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 7

    if-nez p3, :cond_6

    .line 1024
    invoke-virtual {p4, p0}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    :cond_6
    int-to-long v0, p2

    .line 1026
    invoke-virtual {p4, p3, p1, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->addVarint(Ljava/lang/Object;IJ)V

    return-object p3
.end method

.method public static unknownFieldSetFullSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;
    .registers 1

    .line 803
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    return-object v0
.end method

.method public static unknownFieldSetLiteSchema()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;
    .registers 1

    .line 807
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    return-object v0
.end method

.method public static writeBoolList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 254
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 255
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBoolList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeBytesList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    if-eqz p1, :cond_b

    .line 268
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 269
    invoke-interface {p2, p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeBytesList(ILjava/util/List;)V

    :cond_b
    return-void
.end method

.method public static writeDoubleList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 163
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 164
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeDoubleList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeEnumList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 247
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 248
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeEnumList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 233
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 234
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 198
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 199
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFixed64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeFloatList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 170
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 171
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeFloatList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeGroupList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V
    .registers 5

    if-eqz p1, :cond_b

    .line 305
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 306
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeGroupList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    :cond_b
    return-void
.end method

.method public static writeInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 212
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 213
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 177
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 178
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeInt64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeMessageList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V
    .registers 5

    if-eqz p1, :cond_b

    .line 282
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 283
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeMessageList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    :cond_b
    return-void
.end method

.method public static writeSFixed32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 240
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 241
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeSFixed64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 205
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 206
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSFixed64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeSInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 226
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 227
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeSInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 191
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 192
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeSInt64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeStringList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    if-eqz p1, :cond_b

    .line 261
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 262
    invoke-interface {p2, p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeStringList(ILjava/util/List;)V

    :cond_b
    return-void
.end method

.method public static writeUInt32List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 219
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 220
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeUInt64List(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 184
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 185
    invoke-interface {p2, p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Writer;->writeUInt64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method
