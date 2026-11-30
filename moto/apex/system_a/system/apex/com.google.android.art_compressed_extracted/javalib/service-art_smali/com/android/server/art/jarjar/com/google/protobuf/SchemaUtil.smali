.class abstract Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;
.super Ljava/lang/Object;
.source "SchemaUtil.java"


# static fields
.field private static final GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

.field private static final UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

.field private static final UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->getGeneratedMessageClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 25
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->getUnknownFieldSetSchema()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 26
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;

    invoke-direct {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLiteSchema;-><init>()V

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    return-void
.end method

.method static computeSizeBoolList(ILjava/util/List;Z)I
    .registers 3

    .line 604
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    if-eqz p2, :cond_14

    .line 610
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 611
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    :cond_14
    const/4 p2, 0x1

    .line 613
    invoke-static {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result p0

    mul-int/2addr p1, p0

    return p1
.end method

.method static computeSizeBoolListNoTag(Ljava/util/List;)I
    .registers 1

    .line 600
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method static computeSizeByteStringList(ILjava/util/List;)I
    .registers 4

    .line 689
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 693
    :cond_8
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    .line 694
    :goto_d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-ge v1, p0, :cond_21

    .line 695
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result p0

    add-int/2addr v0, p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_21
    return v0
.end method

.method static computeSizeEnumList(ILjava/util/List;Z)I
    .registers 4

    .line 439
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 443
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 446
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 447
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 449
    :cond_18
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeEnumListNoTag(Ljava/util/List;)I
    .registers 5

    .line 418
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 425
    :cond_8
    instance-of v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 426
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 428
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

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

    .line 432
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeFixed32List(ILjava/util/List;Z)I
    .registers 4

    .line 567
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    if-eqz p2, :cond_16

    mul-int/lit8 p1, p1, 0x4

    .line 573
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 574
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 576
    :cond_16
    invoke-static {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result p0

    mul-int/2addr p1, p0

    return p1
.end method

.method static computeSizeFixed32ListNoTag(Ljava/util/List;)I
    .registers 1

    .line 563
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    mul-int/lit8 p0, p0, 0x4

    return p0
.end method

.method static computeSizeFixed64List(ILjava/util/List;Z)I
    .registers 5

    .line 585
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    if-eqz p2, :cond_16

    mul-int/lit8 p1, p1, 0x8

    .line 591
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 592
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    :cond_16
    const-wide/16 v0, 0x0

    .line 594
    invoke-static {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result p0

    mul-int/2addr p1, p0

    return p1
.end method

.method static computeSizeFixed64ListNoTag(Ljava/util/List;)I
    .registers 1

    .line 581
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    mul-int/lit8 p0, p0, 0x8

    return p0
.end method

.method static computeSizeGroupList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I
    .registers 7

    .line 713
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    move v2, v1

    :goto_9
    if-ge v1, v0, :cond_19

    .line 719
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    invoke-static {p0, v3, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeGroupSize(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_19
    return v2
.end method

.method static computeSizeInt32List(ILjava/util/List;Z)I
    .registers 4

    .line 475
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 479
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 482
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 483
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 485
    :cond_18
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 454
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 461
    :cond_8
    instance-of v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 462
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 464
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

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

    .line 468
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeInt64List(ILjava/util/List;Z)I
    .registers 4

    .line 331
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 335
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    move-result v0

    if-eqz p2, :cond_18

    .line 338
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 339
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 341
    :cond_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr v0, p1

    return v0
.end method

.method static computeSizeInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 310
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 317
    :cond_8
    instance-of v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_1e

    .line 318
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 320
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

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

    .line 324
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeMessage(ILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I
    .registers 3

    .line 650
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeMessageSize(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result p0

    return p0
.end method

.method static computeSizeMessageList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I
    .registers 6

    .line 672
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 676
    :cond_8
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr p0, v0

    :goto_d
    if-ge v1, v0, :cond_1d

    .line 678
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 682
    check-cast v2, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    invoke-static {v2, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeMessageSizeNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v2

    add-int/2addr p0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_1d
    return p0
.end method

.method static computeSizeSInt32List(ILjava/util/List;Z)I
    .registers 4

    .line 547
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 552
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 555
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 556
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 558
    :cond_18
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeSInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 526
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 533
    :cond_8
    instance-of v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 534
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 536
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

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

    .line 540
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeSInt64List(ILjava/util/List;Z)I
    .registers 4

    .line 403
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 407
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 410
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 411
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 413
    :cond_18
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeSInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 382
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 389
    :cond_8
    instance-of v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_1e

    .line 390
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 392
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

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

    .line 396
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeStringList(ILjava/util/List;)I
    .registers 6

    .line 618
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 622
    :cond_8
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr p0, v0

    .line 623
    instance-of v2, p1, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    if-eqz v2, :cond_30

    .line 624
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    :goto_13
    if-ge v1, v0, :cond_2f

    .line 626
    invoke-interface {p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

    move-result-object v2

    .line 627
    instance-of v3, v2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    if-eqz v3, :cond_25

    .line 628
    check-cast v2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result v2

    :goto_23
    add-int/2addr p0, v2

    goto :goto_2c

    .line 630
    :cond_25
    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v2

    goto :goto_23

    :goto_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_2f
    return p0

    :cond_30
    :goto_30
    if-ge v1, v0, :cond_4c

    .line 635
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 636
    instance-of v3, v2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    if-eqz v3, :cond_42

    .line 637
    check-cast v2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeBytesSizeNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result v2

    :goto_40
    add-int/2addr p0, v2

    goto :goto_49

    .line 639
    :cond_42
    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeStringSizeNoTag(Ljava/lang/String;)I

    move-result v2

    goto :goto_40

    :goto_49
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    :cond_4c
    return p0
.end method

.method static computeSizeUInt32List(ILjava/util/List;Z)I
    .registers 4

    .line 511
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 515
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 518
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 519
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 521
    :cond_18
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeUInt32ListNoTag(Ljava/util/List;)I
    .registers 5

    .line 490
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 497
    :cond_8
    instance-of v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v2, :cond_1e

    .line 498
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 500
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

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

    .line 504
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static computeSizeUInt64List(ILjava/util/List;Z)I
    .registers 4

    .line 367
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 371
    :cond_8
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    move-result p1

    if-eqz p2, :cond_18

    .line 374
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    .line 375
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0

    .line 377
    :cond_18
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result p0

    mul-int/2addr v0, p0

    add-int/2addr p1, v0

    return p1
.end method

.method static computeSizeUInt64ListNoTag(Ljava/util/List;)I
    .registers 6

    .line 346
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 353
    :cond_8
    instance-of v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v2, :cond_1e

    .line 354
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    move v2, v1

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 356
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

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

    .line 360
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_33
    return v2
.end method

.method static filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 12

    if-nez p3, :cond_3

    return-object p4

    .line 937
    :cond_3
    instance-of v0, p2, Ljava/util/RandomAccess;

    if-eqz v0, :cond_38

    .line 939
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_d
    if-ge v1, v0, :cond_2e

    .line 941
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 942
    invoke-interface {p3, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v5

    if-eqz v5, :cond_27

    if-eq v1, v2, :cond_24

    .line 944
    invoke-interface {p2, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 949
    :cond_27
    invoke-static {p0, p1, v4, p4, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    :goto_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_2e
    if-eq v2, v0, :cond_37

    .line 954
    invoke-interface {p2, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_37
    return-object p4

    .line 957
    :cond_38
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3c
    :goto_3c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 958
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 959
    invoke-interface {p3, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v1

    if-nez v1, :cond_3c

    .line 961
    invoke-static {p0, p1, v0, p4, p5}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object p4

    .line 963
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_3c

    :cond_5a
    return-object p4
.end method

.method private static getGeneratedMessageClass()Ljava/lang/Class;
    .registers 1

    .line 787
    :try_start_0
    const-string v0, "com.android.server.art.jarjar.com.google.protobuf.GeneratedMessageV3"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    :catchall_7
    const/4 v0, 0x0

    return-object v0
.end method

.method private static getUnknownFieldSetSchema()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;
    .registers 3

    const/4 v0, 0x0

    .line 773
    :try_start_1
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->getUnknownFieldSetSchemaClass()Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_8

    return-object v0

    :cond_8
    const/4 v2, 0x0

    .line 777
    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_16

    return-object v1

    :catchall_16
    return-object v0
.end method

.method private static getUnknownFieldSetSchemaClass()Ljava/lang/Class;
    .registers 1

    .line 795
    :try_start_0
    const-string v0, "com.android.server.art.jarjar.com.google.protobuf.UnknownFieldSetSchema"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    :catchall_7
    const/4 v0, 0x0

    return-object v0
.end method

.method static mergeExtensions(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 863
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p2

    .line 864
    invoke-virtual {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 865
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 866
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V

    :cond_11
    return-void
.end method

.method static mergeMap(Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V
    .registers 6

    .line 857
    invoke-static {p1, p3, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, p3, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p2

    .line 856
    invoke-interface {p0, v0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 858
    invoke-static {p1, p3, p4, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method static mergeUnknownFields(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 872
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 873
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 874
    invoke-virtual {p0, v0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 875
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static requireGeneratedMessage(Ljava/lang/Class;)V
    .registers 2

    .line 40
    const-class v0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    if-eqz v0, :cond_1b

    .line 42
    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_1b

    .line 43
    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Message classes must extend GeneratedMessageV3 or GeneratedMessageLite"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    :goto_1b
    return-void
.end method

.method static safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    if-eq p0, p1, :cond_d

    if-eqz p0, :cond_b

    .line 851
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

.method static storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 7

    if-nez p3, :cond_6

    .line 979
    invoke-virtual {p4, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    :cond_6
    int-to-long v0, p2

    .line 981
    invoke-virtual {p4, p3, p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->addVarint(Ljava/lang/Object;IJ)V

    return-object p3
.end method

.method public static unknownFieldSetFullSchema()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;
    .registers 1

    .line 764
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_FULL_SCHEMA:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    return-object v0
.end method

.method public static unknownFieldSetLiteSchema()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;
    .registers 1

    .line 768
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->UNKNOWN_FIELD_SET_LITE_SCHEMA:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    return-object v0
.end method

.method public static writeBoolList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 253
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 254
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBoolList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeBytesList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    if-eqz p1, :cond_b

    .line 267
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 268
    invoke-interface {p2, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeBytesList(ILjava/util/List;)V

    :cond_b
    return-void
.end method

.method public static writeDoubleList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 162
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 163
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeDoubleList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeEnumList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 246
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 247
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeEnumList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 232
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 233
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 197
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 198
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFixed64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeFloatList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 169
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 170
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeFloatList(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeGroupList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 5

    if-eqz p1, :cond_b

    .line 304
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 305
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeGroupList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    :cond_b
    return-void
.end method

.method public static writeInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 211
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 212
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 176
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 177
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeInt64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeMessageList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 5

    if-eqz p1, :cond_b

    .line 281
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 282
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeMessageList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    :cond_b
    return-void
.end method

.method public static writeSFixed32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 239
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 240
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeSFixed64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 204
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 205
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSFixed64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeSInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 225
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 226
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeSInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 190
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 191
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeSInt64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeStringList(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    if-eqz p1, :cond_b

    .line 260
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 261
    invoke-interface {p2, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeStringList(ILjava/util/List;)V

    :cond_b
    return-void
.end method

.method public static writeUInt32List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 218
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 219
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt32List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method

.method public static writeUInt64List(ILjava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Z)V
    .registers 5

    if-eqz p1, :cond_b

    .line 183
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 184
    invoke-interface {p2, p0, p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Writer;->writeUInt64List(ILjava/util/List;Z)V

    :cond_b
    return-void
.end method
