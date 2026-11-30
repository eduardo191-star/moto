.class final Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;
.super Ljava/lang/Object;
.source "CodedOutputStreamWriter.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/Writer;


# instance fields
.field private final output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;


# direct methods
.method private constructor <init>(Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, "output"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    .line 33
    iput-object p0, p1, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->wrapper:Ljava/lang/Object;

    return-void
.end method

.method public static forCodedOutput(Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;)Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->wrapper:Ljava/lang/Object;

    if-eqz v0, :cond_7

    .line 26
    check-cast v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;

    return-object v0

    .line 28
    :cond_7
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;

    invoke-direct {v0, p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;)V

    return-object v0
.end method

.method private writeBoolListInternal(ILcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 635
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 639
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 640
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 642
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 645
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 646
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeBoolNoTag(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 649
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 650
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->getBoolean(I)Z

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeBoolListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 658
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 662
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 663
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeBoolSizeNoTag(Z)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 665
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 668
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 669
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeBoolNoTag(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 672
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 673
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeDeterministicMap(ILcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 4

    .line 1034
    sget-object p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    const/4 p0, 0x0

    throw p0
.end method

.method private writeDoubleListInternal(ILcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 523
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 527
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 528
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 530
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 533
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 534
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeDoubleNoTag(D)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 537
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 538
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->getDouble(I)D

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeDoubleListInternal(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 546
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 550
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 551
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeDoubleSizeNoTag(D)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 553
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 556
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 557
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Double;

    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeDoubleNoTag(D)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 560
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 561
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeEnumListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 579
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 583
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 584
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 586
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 589
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 590
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeEnumNoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 593
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 594
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeEnumListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 602
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 606
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 607
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeEnumSizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 609
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 612
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 613
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeEnumNoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 616
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 617
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeFixed32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 244
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 248
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 249
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 251
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 254
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 255
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 258
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 259
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeFixed32ListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 267
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 271
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 272
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 274
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 277
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 278
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 281
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 282
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeFixed64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 411
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 415
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 416
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 418
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 421
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 422
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 425
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 426
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeFixed64ListInternal(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 434
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 438
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 439
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 441
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 444
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 445
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 448
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 449
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeFloatListInternal(ILcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 467
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 471
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 472
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 474
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 477
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 478
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFloatNoTag(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 481
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 482
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->getFloat(I)F

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeFloatListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 490
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 494
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 495
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeFloatSizeNoTag(F)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 497
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 500
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 501
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFloatNoTag(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 504
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 505
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeInt32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 188
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 192
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 193
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 195
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 198
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 199
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 202
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 203
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeInt32ListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 211
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 215
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 216
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 218
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 221
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 222
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 225
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 226
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeInt64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 299
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 303
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 304
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 306
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 309
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 310
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 313
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 314
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeInt64ListInternal(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 322
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 326
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 327
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 329
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 332
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 333
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 336
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 337
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeSFixed32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 776
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 780
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 781
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 783
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 786
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 787
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 790
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 791
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeSFixed32ListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 799
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 803
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 804
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 806
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 809
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 810
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 813
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 814
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeSFixed64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 832
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 836
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 837
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 839
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 842
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 843
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 846
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 847
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeSFixed64ListInternal(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 855
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 859
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 860
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSFixed64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 862
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 865
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 866
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 869
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 870
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeSInt32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 888
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 892
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 893
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 895
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 898
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 899
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 902
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 903
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeSInt64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 944
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 948
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 949
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 951
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 954
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 955
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 958
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 959
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeSInt64ListInternal(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 967
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 971
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 972
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 974
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 977
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 978
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 981
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 982
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method private writeUInt32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 720
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 724
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 725
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 727
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 730
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 731
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 734
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 735
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->getInt(I)I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeUInt64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_34

    .line 355
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 359
    :goto_b
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1d

    .line 360
    invoke-virtual {p2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 362
    :cond_1d
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 365
    :goto_22
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 366
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 369
    :cond_34
    :goto_34
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result p3

    if-ge v0, p3, :cond_46

    .line 370
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->getLong(I)J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_46
    return-void
.end method

.method private writeUInt64ListInternal(ILjava/util/List;Z)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 378
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 382
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 383
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt64SizeNoTag(J)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 385
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 388
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 389
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 392
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 393
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p3, p1, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method


# virtual methods
.method public fieldOrder()Lcom/android/permission/jarjar/com/google/protobuf/Writer$FieldOrder;
    .registers 1

    .line 38
    sget-object p0, Lcom/android/permission/jarjar/com/google/protobuf/Writer$FieldOrder;->ASCENDING:Lcom/android/permission/jarjar/com/google/protobuf/Writer$FieldOrder;

    return-object p0
.end method

.method public writeBool(IZ)V
    .registers 3

    .line 97
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeBool(IZ)V

    return-void
.end method

.method public writeBoolList(ILjava/util/List;Z)V
    .registers 5

    .line 625
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;

    if-eqz v0, :cond_a

    .line 626
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeBoolListInternal(ILcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;Z)V

    return-void

    .line 628
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeBoolListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V
    .registers 3

    .line 107
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method public writeBytesList(ILjava/util/List;)V
    .registers 6

    const/4 v0, 0x0

    .line 702
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 703
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public writeDouble(ID)V
    .registers 4

    .line 67
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeDouble(ID)V

    return-void
.end method

.method public writeDoubleList(ILjava/util/List;Z)V
    .registers 5

    .line 513
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;

    if-eqz v0, :cond_a

    .line 514
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeDoubleListInternal(ILcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;Z)V

    return-void

    .line 516
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeDoubleListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeEndGroup(I)V
    .registers 3

    .line 163
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    return-void
.end method

.method public writeEnum(II)V
    .registers 3

    .line 72
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeEnum(II)V

    return-void
.end method

.method public writeEnumList(ILjava/util/List;Z)V
    .registers 5

    .line 569
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_a

    .line 570
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeEnumListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V

    return-void

    .line 572
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeEnumListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeFixed32(II)V
    .registers 3

    .line 92
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed32(II)V

    return-void
.end method

.method public writeFixed32List(ILjava/util/List;Z)V
    .registers 5

    .line 234
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_a

    .line 235
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeFixed32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V

    return-void

    .line 237
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeFixed32ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeFixed64(IJ)V
    .registers 4

    .line 87
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFixed64(IJ)V

    return-void
.end method

.method public writeFixed64List(ILjava/util/List;Z)V
    .registers 5

    .line 401
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_a

    .line 402
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeFixed64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V

    return-void

    .line 404
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeFixed64ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeFloat(IF)V
    .registers 3

    .line 62
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeFloat(IF)V

    return-void
.end method

.method public writeFloatList(ILjava/util/List;Z)V
    .registers 5

    .line 457
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;

    if-eqz v0, :cond_a

    .line 458
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeFloatListInternal(ILcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;Z)V

    return-void

    .line 460
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeFloatListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeGroup(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V
    .registers 6

    .line 148
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;

    .line 149
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 150
    invoke-interface {p3, p2, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    .line 151
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 p2, 0x4

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    return-void
.end method

.method public writeGroupList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V
    .registers 6

    const/4 v0, 0x0

    .line 1011
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 1012
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeGroup(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    return-void
.end method

.method public writeInt32(II)V
    .registers 3

    .line 82
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt32(II)V

    return-void
.end method

.method public writeInt32List(ILjava/util/List;Z)V
    .registers 5

    .line 178
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_a

    .line 179
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeInt32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V

    return-void

    .line 181
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeInt32ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeInt64(IJ)V
    .registers 4

    .line 52
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeInt64(IJ)V

    return-void
.end method

.method public writeInt64List(ILjava/util/List;Z)V
    .registers 5

    .line 289
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_a

    .line 290
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeInt64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V

    return-void

    .line 292
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeInt64ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeMap(ILcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V
    .registers 8

    .line 1019
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->isSerializationDeterministic()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1020
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeDeterministicMap(ILcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    return-void

    .line 1023
    :cond_c
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_14
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1024
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v2, 0x2

    invoke-virtual {v1, p1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 1025
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    .line 1026
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v2, v3}, Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    .line 1025
    invoke-virtual {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1027
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, p2, v2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite;->writeTo(Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_14

    :cond_45
    return-void
.end method

.method public writeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V
    .registers 6

    .line 133
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;

    .line 134
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    .line 135
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/Schema;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 136
    invoke-interface {p3, p2, p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method

.method public writeMessageList(ILjava/util/List;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V
    .registers 6

    const/4 v0, 0x0

    .line 996
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 997
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    return-void
.end method

.method public final writeMessageSetItem(ILjava/lang/Object;)V
    .registers 4

    .line 168
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    .line 171
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    if-eqz v0, :cond_c

    .line 169
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeRawMessageSetExtension(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    return-void

    .line 171
    :cond_c
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeMessageSetExtension(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V

    return-void
.end method

.method public writeSFixed32(II)V
    .registers 3

    .line 47
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed32(II)V

    return-void
.end method

.method public writeSFixed32List(ILjava/util/List;Z)V
    .registers 5

    .line 766
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_a

    .line 767
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V

    return-void

    .line 769
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed32ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeSFixed64(IJ)V
    .registers 4

    .line 57
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSFixed64(IJ)V

    return-void
.end method

.method public writeSFixed64List(ILjava/util/List;Z)V
    .registers 5

    .line 822
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_a

    .line 823
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V

    return-void

    .line 825
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSFixed64ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeSInt32(II)V
    .registers 3

    .line 117
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    return-void
.end method

.method public writeSInt32List(ILjava/util/List;Z)V
    .registers 5

    .line 878
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_a

    .line 879
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSInt32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V

    return-void

    .line 881
    :cond_a
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSInt32ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeSInt32ListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 911
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 915
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 916
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeSInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 918
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 921
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 922
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 925
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 926
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeSInt64(IJ)V
    .registers 4

    .line 122
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeSInt64(IJ)V

    return-void
.end method

.method public writeSInt64List(ILjava/util/List;Z)V
    .registers 5

    .line 934
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_a

    .line 935
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSInt64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V

    return-void

    .line 937
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeSInt64ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeStartGroup(I)V
    .registers 3

    .line 157
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    return-void
.end method

.method public writeString(ILjava/lang/String;)V
    .registers 3

    .line 102
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    return-void
.end method

.method public writeStringList(ILjava/util/List;)V
    .registers 6

    const/4 v0, 0x0

    .line 686
    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 687
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public writeUInt32(II)V
    .registers 3

    .line 112
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    return-void
.end method

.method public writeUInt32List(ILjava/util/List;Z)V
    .registers 5

    .line 710
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_a

    .line 711
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeUInt32ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/IntArrayList;Z)V

    return-void

    .line 713
    :cond_a
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeUInt32ListInternal(ILjava/util/List;Z)V

    return-void
.end method

.method public writeUInt32ListInternal(ILjava/util/List;Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p3, :cond_40

    .line 743
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    const/4 v1, 0x2

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeTag(II)V

    move p1, v0

    move p3, p1

    .line 747
    :goto_b
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_23

    .line 748
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr p3, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    .line 750
    :cond_23
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 753
    :goto_28
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_58

    .line 754
    iget-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 757
    :cond_40
    :goto_40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_58

    .line 758
    iget-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p3, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_58
    return-void
.end method

.method public writeUInt64(IJ)V
    .registers 4

    .line 77
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->output:Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->writeUInt64(IJ)V

    return-void
.end method

.method public writeUInt64List(ILjava/util/List;Z)V
    .registers 5

    .line 345
    instance-of v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_a

    .line 346
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeUInt64ListInternal(ILcom/android/permission/jarjar/com/google/protobuf/LongArrayList;Z)V

    return-void

    .line 348
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStreamWriter;->writeUInt64ListInternal(ILjava/util/List;Z)V

    return-void
.end method
